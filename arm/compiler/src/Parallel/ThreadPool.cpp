#include "Parallel/ThreadPool.h"

#ifdef __linux__
#include <pthread.h>
#endif

namespace sycc {

ThreadPool::ThreadPool(unsigned workers) : numWorkers_(workers) {
    if (numWorkers_ == 0) numWorkers_ = 2;
    if (numWorkers_ > 4) numWorkers_ = 4;

    for (unsigned i = 0; i < numWorkers_; i++) {
        threads_.emplace_back(&ThreadPool::workerLoop, this, static_cast<int>(i));
#ifdef __linux__
        // Pin to CPUs 2, 3, ...
        cpu_set_t cpuset;
        CPU_ZERO(&cpuset);
        CPU_SET(2 + i, &cpuset);
        pthread_setaffinity_np(threads_.back().native_handle(), sizeof(cpu_set_t), &cpuset);
#endif
    }
}

ThreadPool::~ThreadPool() { stop(); }

void ThreadPool::submit(Task task) {
    {
        std::lock_guard<std::mutex> lock(mutex_);
        taskQueue_.push(std::move(task));
    }
    cv_.notify_one();
}

void ThreadPool::waitAll() {
    std::unique_lock<std::mutex> lock(mutex_);
    doneCv_.wait(lock, [this]() {
        return taskQueue_.empty() && activeCount_ == 0;
    });
}

void ThreadPool::stop() {
    {
        std::lock_guard<std::mutex> lock(mutex_);
        if (stop_) return;
        stop_ = true;
    }
    cv_.notify_all();
    for (auto& t : threads_)
        if (t.joinable()) t.join();
    threads_.clear();
}

void ThreadPool::workerLoop(int id) {
    (void)id;
    while (true) {
        Task task;
        {
            std::unique_lock<std::mutex> lock(mutex_);
            cv_.wait(lock, [this]() { return stop_ || !taskQueue_.empty(); });
            if (stop_ && taskQueue_.empty()) return;
            task = std::move(taskQueue_.front());
            taskQueue_.pop();
            activeCount_++;
        }
        task();
        {
            std::lock_guard<std::mutex> lock(mutex_);
            activeCount_--;
            doneCv_.notify_all();
        }
    }
}

} // namespace sycc

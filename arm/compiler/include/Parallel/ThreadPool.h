#pragma once

#include <condition_variable>
#include <functional>
#include <mutex>
#include <queue>
#include <thread>
#include <vector>

namespace sycc {

// ==========================================================================
// ThreadPool — fixed-size worker pool with producer-consumer queue.
// Workers are pinned to CPUs 2-3 via pthread_setaffinity_np.
// ==========================================================================
class ThreadPool {
public:
    using Task = std::function<void()>;

    explicit ThreadPool(unsigned workers = 0);
    ~ThreadPool();

    unsigned workers() const { return numWorkers_; }

    // Submit a task to the queue.
    void submit(Task task);

    // Wait until all submitted tasks complete (barrier).
    void waitAll();

    // Stop all workers (called on destruction).
    void stop();

private:
    void workerLoop(int id);

    unsigned numWorkers_ = 0;
    std::vector<std::thread> threads_;
    std::queue<Task> taskQueue_;
    std::mutex mutex_;
    std::condition_variable cv_;
    std::condition_variable doneCv_;
    bool stop_ = false;
    int activeCount_ = 0;
};

} // namespace sycc

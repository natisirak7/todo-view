class Todo < ApplicationRecord
  validates :title, presence: true,
                    uniqueness: { message: "A todo with this title already exists." },
                    length: { minimum: 3, maximum: 100,
                              too_short: "Title must be at least %{count} characters long.",
                              too_long: "Title cannot exceed %{count} characters." }

  validates :description, length: { maximum: 500,
                                    too_long: "Description cannot exceed %{count} characters." },
                          allow_nil: true 


  validates :status, presence: true,
                     inclusion: { in: %w[pending completed],
                                  message: "%{value} is not a valid status. Must be 'pending' or 'completed'." }
end
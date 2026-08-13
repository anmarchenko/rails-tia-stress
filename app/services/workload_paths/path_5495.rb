# frozen_string_literal: true

module WorkloadPaths
  class Path5495
    INDEX = 5495
    MODEL_OFFSETS = [193, 126, 119, 28, 44, 56, 187, 155, 7, 94, 176, 68].freeze
    SALT = 92309

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end

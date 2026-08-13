# frozen_string_literal: true

module WorkloadPaths
  class Path4092
    INDEX = 4092
    MODEL_OFFSETS = [122, 91, 145, 159, 104, 81, 42, 79].freeze
    SALT = 20394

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

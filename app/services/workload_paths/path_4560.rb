# frozen_string_literal: true

module WorkloadPaths
  class Path4560
    INDEX = 4560
    MODEL_OFFSETS = [120, 32, 7, 95, 173, 159, 187, 168, 121, 14, 151, 77].freeze
    SALT = 72894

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

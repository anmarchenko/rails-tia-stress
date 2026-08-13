# frozen_string_literal: true

module WorkloadPaths
  class Path4438
    INDEX = 4438
    MODEL_OFFSETS = [156, 37, 176, 149, 96, 159].freeze
    SALT = 10757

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

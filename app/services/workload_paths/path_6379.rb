# frozen_string_literal: true

module WorkloadPaths
  class Path6379
    INDEX = 6379
    MODEL_OFFSETS = [156, 194, 15, 178, 48, 126, 16, 98].freeze
    SALT = 60642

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6551
    INDEX = 6551
    MODEL_OFFSETS = [58, 70, 104, 187, 46, 88, 150, 9, 120, 5, 15, 108].freeze
    SALT = 65786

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

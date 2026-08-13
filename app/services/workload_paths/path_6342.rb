# frozen_string_literal: true

module WorkloadPaths
  class Path6342
    INDEX = 6342
    MODEL_OFFSETS = [183, 129, 112, 188, 141, 119, 65, 113, 136, 54, 29, 9].freeze
    SALT = 47066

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

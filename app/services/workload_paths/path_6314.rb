# frozen_string_literal: true

module WorkloadPaths
  class Path6314
    INDEX = 6314
    MODEL_OFFSETS = [69, 113, 169, 181, 58, 157, 197, 138, 178].freeze
    SALT = 65409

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

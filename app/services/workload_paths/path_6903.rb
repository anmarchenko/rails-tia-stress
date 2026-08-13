# frozen_string_literal: true

module WorkloadPaths
  class Path6903
    INDEX = 6903
    MODEL_OFFSETS = [100, 49, 102, 12, 2, 171, 13].freeze
    SALT = 19369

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

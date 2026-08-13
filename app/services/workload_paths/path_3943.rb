# frozen_string_literal: true

module WorkloadPaths
  class Path3943
    INDEX = 3943
    MODEL_OFFSETS = [118, 182, 67, 142, 189, 36, 62, 140, 27, 50, 120, 82].freeze
    SALT = 87940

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

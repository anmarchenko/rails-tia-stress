# frozen_string_literal: true

module WorkloadPaths
  class Path2574
    INDEX = 2574
    MODEL_OFFSETS = [111, 173, 103].freeze
    SALT = 36410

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

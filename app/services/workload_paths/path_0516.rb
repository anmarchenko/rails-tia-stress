# frozen_string_literal: true

module WorkloadPaths
  class Path0516
    INDEX = 516
    MODEL_OFFSETS = [115, 169, 143, 48, 63, 35, 91, 8, 72].freeze
    SALT = 44994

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

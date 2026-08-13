# frozen_string_literal: true

module WorkloadPaths
  class Path1016
    INDEX = 1016
    MODEL_OFFSETS = [140, 88, 197, 169, 15, 21, 148, 194].freeze
    SALT = 99787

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

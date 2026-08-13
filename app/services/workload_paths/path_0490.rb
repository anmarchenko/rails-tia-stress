# frozen_string_literal: true

module WorkloadPaths
  class Path0490
    INDEX = 490
    MODEL_OFFSETS = [89, 153, 160, 141, 82, 74, 71].freeze
    SALT = 82325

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

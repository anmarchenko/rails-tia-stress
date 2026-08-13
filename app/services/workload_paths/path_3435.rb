# frozen_string_literal: true

module WorkloadPaths
  class Path3435
    INDEX = 3435
    MODEL_OFFSETS = [115, 156, 50, 198, 153, 34, 26, 97, 46, 70, 137].freeze
    SALT = 34680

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

# frozen_string_literal: true

module WorkloadPaths
  class Path4823
    INDEX = 4823
    MODEL_OFFSETS = [87, 22, 78, 30, 170, 155, 177, 93].freeze
    SALT = 33507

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

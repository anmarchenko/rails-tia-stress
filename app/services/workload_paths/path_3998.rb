# frozen_string_literal: true

module WorkloadPaths
  class Path3998
    INDEX = 3998
    MODEL_OFFSETS = [68, 0, 33, 65, 197, 15, 20, 97].freeze
    SALT = 70471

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

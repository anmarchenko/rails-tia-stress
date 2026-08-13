# frozen_string_literal: true

module WorkloadPaths
  class Path3758
    INDEX = 3758
    MODEL_OFFSETS = [157, 101, 144, 170, 138, 11, 52, 160, 129].freeze
    SALT = 71857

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

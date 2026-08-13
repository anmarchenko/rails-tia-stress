# frozen_string_literal: true

module WorkloadPaths
  class Path3689
    INDEX = 3689
    MODEL_OFFSETS = [88, 96, 174, 103, 199, 118, 49, 21, 188, 112, 149, 185].freeze
    SALT = 55733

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

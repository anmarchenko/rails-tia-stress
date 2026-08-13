# frozen_string_literal: true

module WorkloadPaths
  class Path3117
    INDEX = 3117
    MODEL_OFFSETS = [116, 182, 40, 169, 184, 117, 26, 170, 16, 140, 58].freeze
    SALT = 99939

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

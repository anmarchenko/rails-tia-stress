# frozen_string_literal: true

module WorkloadPaths
  class Path3036
    INDEX = 3036
    MODEL_OFFSETS = [35, 25, 132, 175, 88, 140, 90].freeze
    SALT = 49029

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

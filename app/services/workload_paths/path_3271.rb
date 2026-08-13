# frozen_string_literal: true

module WorkloadPaths
  class Path3271
    INDEX = 3271
    MODEL_OFFSETS = [15, 70, 168, 167, 40, 55, 87, 141].freeze
    SALT = 25464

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

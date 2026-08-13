# frozen_string_literal: true

module WorkloadPaths
  class Path3815
    INDEX = 3815
    MODEL_OFFSETS = [27, 170, 184, 91, 135, 118, 137, 181, 120, 14, 54].freeze
    SALT = 83196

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

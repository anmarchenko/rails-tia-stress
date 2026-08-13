# frozen_string_literal: true

module WorkloadPaths
  class Path3692
    INDEX = 3692
    MODEL_OFFSETS = [197, 171, 188, 91, 52, 54].freeze
    SALT = 15439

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

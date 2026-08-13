# frozen_string_literal: true

module WorkloadPaths
  class Path1651
    INDEX = 1651
    MODEL_OFFSETS = [44, 173, 139, 50, 196, 52].freeze
    SALT = 95654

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

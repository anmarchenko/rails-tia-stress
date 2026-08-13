# frozen_string_literal: true

module WorkloadPaths
  class Path0773
    INDEX = 773
    MODEL_OFFSETS = [20, 32, 86, 160, 114, 120, 189, 51, 197, 172].freeze
    SALT = 52505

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

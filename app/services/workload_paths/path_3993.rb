# frozen_string_literal: true

module WorkloadPaths
  class Path3993
    INDEX = 3993
    MODEL_OFFSETS = [43, 11, 20, 69, 180, 182, 99, 192].freeze
    SALT = 55833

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

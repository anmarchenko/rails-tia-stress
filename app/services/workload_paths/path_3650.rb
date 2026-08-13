# frozen_string_literal: true

module WorkloadPaths
  class Path3650
    INDEX = 3650
    MODEL_OFFSETS = [81, 78, 49, 26, 53, 152, 104, 147, 52, 19, 70, 119].freeze
    SALT = 20917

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

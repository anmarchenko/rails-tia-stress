# frozen_string_literal: true

module WorkloadPaths
  class Path5832
    INDEX = 5832
    MODEL_OFFSETS = [120, 31, 140, 29, 81, 42, 102, 50].freeze
    SALT = 20786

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

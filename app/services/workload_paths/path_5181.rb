# frozen_string_literal: true

module WorkloadPaths
  class Path5181
    INDEX = 5181
    MODEL_OFFSETS = [180, 52, 168, 110].freeze
    SALT = 21906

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

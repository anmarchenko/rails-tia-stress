# frozen_string_literal: true

module WorkloadPaths
  class Path5512
    INDEX = 5512
    MODEL_OFFSETS = [74, 50, 177, 120, 13, 148, 5, 136, 42, 108, 111, 38].freeze
    SALT = 73710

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

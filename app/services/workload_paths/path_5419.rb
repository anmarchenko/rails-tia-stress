# frozen_string_literal: true

module WorkloadPaths
  class Path5419
    INDEX = 5419
    MODEL_OFFSETS = [165, 18, 101, 184, 186, 167, 55].freeze
    SALT = 17120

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

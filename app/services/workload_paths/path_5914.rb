# frozen_string_literal: true

module WorkloadPaths
  class Path5914
    INDEX = 5914
    MODEL_OFFSETS = [160, 10, 116, 2, 103, 113].freeze
    SALT = 35963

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

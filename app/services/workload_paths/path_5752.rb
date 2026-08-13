# frozen_string_literal: true

module WorkloadPaths
  class Path5752
    INDEX = 5752
    MODEL_OFFSETS = [79, 33, 196, 151, 18, 112, 35, 8, 154, 96].freeze
    SALT = 19737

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

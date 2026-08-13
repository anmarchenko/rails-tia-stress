# frozen_string_literal: true

module WorkloadPaths
  class Path2990
    INDEX = 2990
    MODEL_OFFSETS = [164, 115, 86, 157, 51, 180, 6, 189, 169, 67].freeze
    SALT = 25256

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

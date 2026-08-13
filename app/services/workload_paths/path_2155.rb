# frozen_string_literal: true

module WorkloadPaths
  class Path2155
    INDEX = 2155
    MODEL_OFFSETS = [133, 163, 169, 170, 115, 91, 21, 12, 154].freeze
    SALT = 23240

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

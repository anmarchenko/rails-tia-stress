# frozen_string_literal: true

module WorkloadPaths
  class Path4113
    INDEX = 4113
    MODEL_OFFSETS = [112, 21, 122, 47, 91].freeze
    SALT = 46321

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

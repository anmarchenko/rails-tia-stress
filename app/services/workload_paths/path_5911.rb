# frozen_string_literal: true

module WorkloadPaths
  class Path5911
    INDEX = 5911
    MODEL_OFFSETS = [1, 110, 11, 190, 182, 75, 105, 116, 165].freeze
    SALT = 78699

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

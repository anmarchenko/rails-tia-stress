# frozen_string_literal: true

module WorkloadPaths
  class Path5855
    INDEX = 5855
    MODEL_OFFSETS = [54, 190, 92, 159, 169, 76, 56, 176, 140, 172, 35].freeze
    SALT = 35930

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

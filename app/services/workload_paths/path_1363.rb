# frozen_string_literal: true

module WorkloadPaths
  class Path1363
    INDEX = 1363
    MODEL_OFFSETS = [185, 162, 88, 55, 169, 7, 40, 1, 10, 171, 37, 76].freeze
    SALT = 61230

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

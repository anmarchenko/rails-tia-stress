# frozen_string_literal: true

module WorkloadPaths
  class Path1641
    INDEX = 1641
    MODEL_OFFSETS = [114, 75, 33, 169, 32, 40, 76, 50, 2, 25].freeze
    SALT = 64739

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

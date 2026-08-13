# frozen_string_literal: true

module WorkloadPaths
  class Path2360
    INDEX = 2360
    MODEL_OFFSETS = [164, 159, 122, 130, 119, 118, 47].freeze
    SALT = 87863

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

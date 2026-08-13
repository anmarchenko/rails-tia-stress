# frozen_string_literal: true

module WorkloadPaths
  class Path4291
    INDEX = 4291
    MODEL_OFFSETS = [52, 24, 7, 23, 86, 90, 142, 83, 31, 78].freeze
    SALT = 77572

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

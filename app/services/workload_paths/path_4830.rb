# frozen_string_literal: true

module WorkloadPaths
  class Path4830
    INDEX = 4830
    MODEL_OFFSETS = [29, 81, 74, 53, 23, 76, 161, 120, 73, 143, 122, 165].freeze
    SALT = 43896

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

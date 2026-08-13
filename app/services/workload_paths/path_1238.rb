# frozen_string_literal: true

module WorkloadPaths
  class Path1238
    INDEX = 1238
    MODEL_OFFSETS = [37, 55, 72, 73, 35, 74, 27, 76].freeze
    SALT = 15501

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

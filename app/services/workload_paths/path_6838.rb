# frozen_string_literal: true

module WorkloadPaths
  class Path6838
    INDEX = 6838
    MODEL_OFFSETS = [39, 7, 37, 59, 15, 41, 0, 80, 74, 99, 104, 65].freeze
    SALT = 20104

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

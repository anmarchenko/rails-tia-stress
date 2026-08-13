# frozen_string_literal: true

module WorkloadPaths
  class Path5827
    INDEX = 5827
    MODEL_OFFSETS = [137, 58, 104, 35, 97, 174, 61, 74, 46, 93, 131, 26].freeze
    SALT = 84750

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

# frozen_string_literal: true

module WorkloadPaths
  class Path6965
    INDEX = 6965
    MODEL_OFFSETS = [112, 68, 159, 156, 187, 189, 164, 169, 25, 24].freeze
    SALT = 93057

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

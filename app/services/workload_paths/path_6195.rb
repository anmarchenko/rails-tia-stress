# frozen_string_literal: true

module WorkloadPaths
  class Path6195
    INDEX = 6195
    MODEL_OFFSETS = [37, 63, 12, 138, 178, 102, 194].freeze
    SALT = 60475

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

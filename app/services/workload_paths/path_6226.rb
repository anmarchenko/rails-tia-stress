# frozen_string_literal: true

module WorkloadPaths
  class Path6226
    INDEX = 6226
    MODEL_OFFSETS = [25, 163, 22, 84, 117, 158, 125].freeze
    SALT = 38424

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

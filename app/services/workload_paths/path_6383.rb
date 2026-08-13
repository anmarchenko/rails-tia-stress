# frozen_string_literal: true

module WorkloadPaths
  class Path6383
    INDEX = 6383
    MODEL_OFFSETS = [31, 182, 196, 101, 173, 0, 155, 49, 81, 149].freeze
    SALT = 42206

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

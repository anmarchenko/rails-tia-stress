# frozen_string_literal: true

module WorkloadPaths
  class Path6868
    INDEX = 6868
    MODEL_OFFSETS = [54, 137, 0, 188, 68, 67, 66, 77].freeze
    SALT = 39326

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

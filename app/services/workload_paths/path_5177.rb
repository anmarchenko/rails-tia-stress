# frozen_string_literal: true

module WorkloadPaths
  class Path5177
    INDEX = 5177
    MODEL_OFFSETS = [150, 111, 164, 176, 4, 2, 163, 143].freeze
    SALT = 99699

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

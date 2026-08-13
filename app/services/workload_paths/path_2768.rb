# frozen_string_literal: true

module WorkloadPaths
  class Path2768
    INDEX = 2768
    MODEL_OFFSETS = [53, 15, 113, 151, 196, 167, 61, 148, 160, 87, 181].freeze
    SALT = 81639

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

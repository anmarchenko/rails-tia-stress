# frozen_string_literal: true

module WorkloadPaths
  class Path5098
    INDEX = 5098
    MODEL_OFFSETS = [97, 6, 158, 39, 159].freeze
    SALT = 37682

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
